From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.9.0 -> 1.10.0
Date: Thu, 09 Jul 2026 07:33:13 +0000
Message-ID: <539660.c4922718228@nixpkgs.nixlore.dev>
In-Reply-To: <539660@nixpkgs.nixlore.dev>
References: <539660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539660#issuecomment-4922718228
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schembriaiden As the livekit-libwebrtc build failure is independent of the Zed update, you can revert that failing fix so we can already merge the update, and then fix livekit-libwebrtc in a separate PR.

Edit: WIP PR for livekit-libwebrtc is at https://github.com/NixOS/nixpkgs/pull/539857 though I also have yet to fix the `install_name_tool` failure.
Edit 2: `install_name_tool` failure is fixed but the license script also needs some fixing
