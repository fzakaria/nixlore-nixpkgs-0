From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Mon, 16 Nov 2026 21:26:41 +0000
Message-ID: <589181.c6929880934@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181#issuecomment-6929880934
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR marked as draft as there seem to be some issues in displaying the UI itself on my machine, but as those issues exist also with the official binary I think putting the existing work out here to show something is happening is still valuable. I suspect there to be some kind of failure in communication between the UI library and my Wayland compositor, but investigating that will take some time yet.

EDIT: It turned out to be something the `dioxys` crate inherits from Tauri, and thus was fixed by wrapping the GUI executable.
