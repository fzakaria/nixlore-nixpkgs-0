From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Tue, 30 Sep 2025 12:45:37 +0000
Message-ID: <445583.c3351915774@nixpkgs.nixlore.dev>
In-Reply-To: <445583@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#issuecomment-3351915774
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kachick If I understand correctly, you can work around your issue by using the X11 version and disable auto pasting, like so:
Run ``ringboard config x11 --auto-paste false`` and then restart ringboard-x11 with ``systemctl restart --user ringboard-x11``.
``Shift+Insert`` or even ``Ctrl+V`` will will work after selecting an item.
