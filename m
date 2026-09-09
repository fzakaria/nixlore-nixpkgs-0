From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stored XSS via unsafe YAML parsing in MLflow
Date: Wed, 09 Sep 2026 00:27:34 +0000
Message-ID: <507918.c5593864927@nixpkgs.nixlore.dev>
In-Reply-To: <507918@nixpkgs.nixlore.dev>
References: <507918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507918#issuecomment-5593864927
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `mlflow-server` 3.11.1 and the latest bumps are to 3.15.2 by 9bddf661d0ae on master and 3.12.0 by 1f778585143e on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
