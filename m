From: "Crdr0122" <Crdr0122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/NIXOS_OZONE_WL: NIXOS_OZONE_WL is outdated for newer electron apps
Date: Sat, 15 Nov 2025 08:45:08 +0000
Message-ID: <461622.c3536215482@nixpkgs.nixlore.dev>
In-Reply-To: <461622@nixpkgs.nixlore.dev>
References: <461622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461622#issuecomment-3536215482
X-GitHub-Login: Crdr0122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> No, it's different in every single app. So you'd have to change apps en masse, or add a hook for this.

I see. In the end this flag wouldn't break anything in newer electron versions, so I guess it's okay to leave it there until whoever maintains the individual app decides to remove it. 
The biggest change needed should be the documentation, to say that the variable is no longer useful for newer electron apps. I have added a note on the nixos wiki about this, and I'm not sure if this is documented anywhere else.
