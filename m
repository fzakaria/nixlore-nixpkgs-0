From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.0.0 -> 1.1.0
Date: Thu, 26 Nov 2026 22:32:54 +0000
Message-ID: <593663.c7204776389@nixpkgs.nixlore.dev>
In-Reply-To: <593663@nixpkgs.nixlore.dev>
References: <593663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593663#issuecomment-7204776389
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added dependency for -cuda and disabled the failing test that seems to try to access sycl compatible hardware.
