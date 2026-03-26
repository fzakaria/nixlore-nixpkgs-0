From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Thu, 26 Mar 2026 21:34:40 +0000
Message-ID: <503470.c4138373712@nixpkgs.nixlore.dev>
In-Reply-To: <503470@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#issuecomment-4138373712
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two build issues I found while trying to run nixpkgs-review-gha: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/23618187601
- the darwin builds only work if the file system is case sensitive (as the linux binary archive has similarly named files/folders)
- the aarch64-linux build fails because `--disable-eme` is not a valid configuration for this architecture. Should this be prevented by `buildMozillaMach` or by this package?
