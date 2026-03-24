From: "DeimElias" <DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbz: init at 1.2.2
Date: Tue, 24 Mar 2026 03:23:27 +0000
Message-ID: <498106.c4115116195@nixpkgs.nixlore.dev>
In-Reply-To: <498106@nixpkgs.nixlore.dev>
References: <498106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498106#issuecomment-4115116195
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DeimElias It was enough for me to just add `wrapGAppsHook3` to nativeBuildInputs. Please test again.

It's working, indeed. However, your build process wraps the wrapped app:

https://github.com/user-attachments/assets/d00c1fd3-9cfe-4313-aa2a-2c77ac7883fc

This would be solved with the part where I suggest using the gappsWrapperArgs to add the libraries needed to the gnome wrapper. It's just to have a clean build process...
