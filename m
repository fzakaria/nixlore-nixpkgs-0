From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: allow customizing Cargo features
Date: Thu, 10 Dec 2026 13:09:49 +0000
Message-ID: <598625.c7587090494@nixpkgs.nixlore.dev>
In-Reply-To: <598625@nixpkgs.nixlore.dev>
References: <598625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598625#issuecomment-7587090494
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210130949.5OVf_yEKjay-42gl52Y3WvSBn8feaYCoKKj30Sk-r3E@z>

> If you strip out everything but the features you demonstrated in the description, how long does a build take?

With only `sources-journald transforms-remap sinks-vector tls-ring`, I built in about 7 minutes on x86_64-linux (22 cores).
