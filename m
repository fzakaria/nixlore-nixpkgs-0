From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: fix build on Darwin
Date: Mon, 23 Mar 2026 18:24:48 +0000
Message-ID: <483431.c4112791108@nixpkgs.nixlore.dev>
In-Reply-To: <483431@nixpkgs.nixlore.dev>
References: <483431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483431#issuecomment-4112791108
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the x86_64 failure, but not the aarch64 failure. But it looks like these tests may just be flaky in general.
