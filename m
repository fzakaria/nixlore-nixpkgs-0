From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: agents sandboxing
Date: Sat, 12 Sep 2026 11:19:35 +0000
Message-ID: <562324.c5645562171@nixpkgs.nixlore.dev>
In-Reply-To: <562324@nixpkgs.nixlore.dev>
References: <562324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562324#issuecomment-5645562171
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have added nodejs to the wrapper before on the premise that it's required by builtin language servers (i.e., those bundled with Zed, not added through extensions) and it isn't optional either. As this is a builtin feature and bubblewrap very likely is part of most users' system closure already, I think it's ok to skip the overhead of making this configurable or even opt-in.
