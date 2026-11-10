From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootvine: init at 0.1.3
Date: Tue, 10 Nov 2026 13:46:39 +0000
Message-ID: <576720.c6768982384@nixpkgs.nixlore.dev>
In-Reply-To: <576720@nixpkgs.nixlore.dev>
References: <576720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576720#issuecomment-6768982384
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Is there an option for doing this or this is something I will have to do in `postBuild` ?

`cargoBuildFlags = [ "--bin" "bootvine" ];` should do the job.
