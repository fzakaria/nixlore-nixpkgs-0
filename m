From: "hellerbarde" <hellerbarde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: saving password fails
Date: Sat, 23 Aug 2025 23:10:23 +0000
Message-ID: <428545.c3217468258@nixpkgs.nixlore.dev>
In-Reply-To: <428545@nixpkgs.nixlore.dev>
References: <428545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428545#issuecomment-3217468258
X-GitHub-Login: hellerbarde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that for me the path is actually `/org/freedesktop/secrets/collection/kdewallet`. This is not something configured inside Prusa-Slicer. It comes from DBus and is the answer to `/org/freedesktop/secrets GetAll org.freedesktop.Secret.Service`. 

Is it possible that you have your secret service configuration incorrectly set up? 

What Desktop Environment are you using?
