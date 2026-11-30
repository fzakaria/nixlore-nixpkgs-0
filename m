From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] blender: 5.2.3 -> 5.3.1
Date: Mon, 30 Nov 2026 21:01:19 +0000
Message-ID: <583448.c7291802519@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448#issuecomment-7291802519
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara What Nvidia driver version are you using? Per upstream 620+ is required (I’m not currently using that version though so haven’t tested yet).

update: okay testing on 620 it says not supported. It’s enabled in the config and the lib is there though so will have to debug. I don’t consider this a blocker to merge though, since it’s a new feature not a regression.
