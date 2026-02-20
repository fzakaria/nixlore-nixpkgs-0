From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.3.1 -> 2.3.2
Date: Fri, 20 Feb 2026 11:48:04 +0000
Message-ID: <480799.c3933530013@nixpkgs.nixlore.dev>
In-Reply-To: <480799@nixpkgs.nixlore.dev>
References: <480799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480799#issuecomment-3933530013
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TheStachelfisch When using fractional display scaling on Wayland, blurry text in XWayland seems unavoidable in all apps, unfortunately

Yes of course, but there should be a way to get Orca Slicer to run Wayland natively. [This Orca Slicer PR](https://github.com/OrcaSlicer/OrcaSlicer/pull/11518) suggests that it should run with Wayland support with GLFW built with Wayland, but the GLFW we package in Nix already has Wayland support.
I tried running Orca Slicer with all kinds of launch environment variables and whatnot, but couldn't get it to use Wayland. It always used X11.
