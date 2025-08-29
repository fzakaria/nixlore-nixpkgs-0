From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Fri, 29 Aug 2025 10:01:19 +0000
Message-ID: <438033.c3236471923@nixpkgs.nixlore.dev>
In-Reply-To: <438033@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#issuecomment-3236471923
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dwt please find below a rough/draft patch with which `nix build .#signal-desktop.webrtc` builds without error. Hopefully that's a helpful kickstart.

[signal-desktop.webrtc-darwin.patch](https://github.com/user-attachments/files/22043023/signal-desktop.webrtc-darwin.patch)
