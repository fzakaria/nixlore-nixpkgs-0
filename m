From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Wed, 08 Oct 2025 16:32:12 +0000
Message-ID: <448901.c3382352276@nixpkgs.nixlore.dev>
In-Reply-To: <448901@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#issuecomment-3382352276
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be that some native dependencies differ between platforms. Happens all the time with electron apps and big desktop GUIs in nodejs like tauri. If that hash is consistent, we should just do `hash = if stdenv.hostPlatform.isLinux then "sha256-y+WZF30R/+nvAVr50SWmMN5kfVb1kYiylAd1IBftoVA=" else "sha256-qUu6dNJN/hORNnWObCktsrUpw3Fk0Mb2248TzVCJ1q4=";`.
