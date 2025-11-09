From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: Browser source codecs missing
Date: Sun, 09 Nov 2025 17:31:33 +0000
Message-ID: <429162.c3508552085@nixpkgs.nixlore.dev>
In-Reply-To: <429162@nixpkgs.nixlore.dev>
References: <429162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429162#issuecomment-3508552085
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would make H.264/AVC available and elevate it to the level of Flatpak. 😊
(H.265/HEVC still unavailable)

Codec Check
https://github.com/user-attachments/assets/efd4ef5f-3e95-4800-ae5c-bdfa2ff63304

~~For unknown reasons, PR #458774 drops the ability to record with NVENC.
I left a comment there with further information regarding this matter.~~

---

Do you happen to know how one could manually override the deactivation of hardware acceleration?
```
info: [obs-browser]: Blacklisted driver detected, disabling browser source hardware acceleration.
```
