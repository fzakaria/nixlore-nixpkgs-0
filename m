From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.6.21 -> 2.7.7
Date: Sun, 10 May 2026 06:13:00 +0000
Message-ID: <507810.c4414595123@nixpkgs.nixlore.dev>
In-Reply-To: <507810@nixpkgs.nixlore.dev>
References: <507810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507810#issuecomment-4414595123
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The passthru tests will fail as I believe they use authentication that is depreciated in 2.7 .
Ideally it would be great if we had `openvpn2_6` and `openvpn2_7` with 2.6 being the default as openvpn generally has two supported versions for a year or two, I don't really use this anymore and don't have the time at the moment but it would be a fun contribution for anyone looking for something.
