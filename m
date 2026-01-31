From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigervnc: 1.15.0 -> 1.16.0
Date: Sat, 31 Jan 2026 23:03:48 +0000
Message-ID: <483228.c3829538133@nixpkgs.nixlore.dev>
In-Reply-To: <483228@nixpkgs.nixlore.dev>
References: <483228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483228#issuecomment-3829538133
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking forward to this merge to test the new wayland vnc server in 1.16: "Added a new server called w0vncserver for sharing Wayland desktops"

FYI, this PR in its current state will not make the `w0vncserver` binary available. The derivation will need to be updated to compile it.
