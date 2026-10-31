From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: dropping cap_sys_nice wrapper in favor of rtkit causes SIGKILL (RLIMIT_RTTIME) during >200ms kernel DRM ioctls
Date: Sat, 31 Oct 2026 20:14:09 +0000
Message-ID: <581510.c6548584843@nixpkgs.nixlore.dev>
In-Reply-To: <581510@nixpkgs.nixlore.dev>
References: <581510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581510#issuecomment-6548584843
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already opened a draft PR on Hyprland (https://github.com/hyprwm/Hyprland/pull/16737), feel free to test and share feedback. In the meantime you can set `HYPRLAND_NO_RT=1` to workaround this.
