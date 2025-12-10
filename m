From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diod: 1.0.24 -> 1.1.0
Date: Wed, 10 Dec 2025 11:57:47 +0000
Message-ID: <469384.c3636739911@nixpkgs.nixlore.dev>
In-Reply-To: <469384@nixpkgs.nixlore.dev>
References: <469384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469384#issuecomment-3636739911
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally seems to work (note I had to also introduce an overlay because otherwise the module would still load diod from unmodified nixpkgs and it doesn't provide a package option), but personally couldn't get it to mount with the default settings which includes `allsquash`. Setting it to `false` and running the daemon as root allowed mounting exports, but I couldn't figure out how to do it when running as `nobody`. Always got `error remapping user: Operation not permitted`.
