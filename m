From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: drop fortify from device code
Date: Tue, 20 Oct 2026 21:50:50 +0000
Message-ID: <575156.c6302433443@nixpkgs.nixlore.dev>
In-Reply-To: <575156@nixpkgs.nixlore.dev>
References: <575156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575156#issuecomment-6302433443
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tangential, but I wonder if we could get `cc-wrapper`'s hardening to become offload-aware globally. Right now all SYCL packages work around this I believe
