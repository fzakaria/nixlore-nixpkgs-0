From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblqr1: fix build on darwin
Date: Mon, 22 Dec 2025 18:20:44 +0000
Message-ID: <473298.c3683373937@nixpkgs.nixlore.dev>
In-Reply-To: <473298@nixpkgs.nixlore.dev>
References: <473298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473298#issuecomment-3683373937
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve
Thank you.
I think at least the problem introduced by gcc15 fix should be fixed (as it built successfully on `x86_64-darwin`).
One of its' dependencies probably failed on `aarch64-darwin` in review run, so it should be fine there too when that something is fixed on `staging-next`.
