From: "RoadRoller01" <RoadRoller01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache: Ability to set `max_size`, cache `sloppiness`, and other parameters with `extraConfig`
Date: Fri, 27 Mar 2026 04:55:53 +0000
Message-ID: <446353.c4140188734@nixpkgs.nixlore.dev>
In-Reply-To: <446353@nixpkgs.nixlore.dev>
References: <446353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446353#issuecomment-4140188734
X-GitHub-Login: RoadRoller01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run this to change it:
```nu
sudo ccache --dir /var/cache/ccache/ -M 50G
```
