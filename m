From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add kmscon support
Date: Mon, 30 Nov 2026 19:29:43 +0000
Message-ID: <565314.r6119083880@nixpkgs.nixlore.dev>
In-Reply-To: <565314@nixpkgs.nixlore.dev>
References: <565314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565314#pullrequestreview-6119083880
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ok, actually, while it indeed works, I've hit an issue when changing kmscon font. When kmscon starts it's fine, but when Ly launches, kmscon settings are ignored and defaults are used.
