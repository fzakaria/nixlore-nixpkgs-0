From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uzdoom: init at 4.14.3
Date: Sun, 30 Nov 2025 18:25:32 +0000
Message-ID: <466404.c3593032833@nixpkgs.nixlore.dev>
In-Reply-To: <466404@nixpkgs.nixlore.dev>
References: <466404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466404#issuecomment-3593032833
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied your patch, thanks!

Looking at upstream's CI for macOS and their build instruction, they explicitly set `-DOPENAL_INCLUDE_DIR` and `-DOPENAL_LIBRARY`:
- https://github.com/UZDoom/UZDoom/blob/trunk/.github/workflows/continuous_integration.yml#L50
- https://github.com/UZDoom/UZDoom/wiki/Compilation#macos.

Maybe we also need to do this?
