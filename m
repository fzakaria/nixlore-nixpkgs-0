From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlflow{,-server}: fix server startup and missing UI
Date: Tue, 19 May 2026 14:32:32 +0000
Message-ID: <519345.c4488809666@nixpkgs.nixlore.dev>
In-Reply-To: <519345@nixpkgs.nixlore.dev>
References: <519345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519345#issuecomment-4488809666
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the review :)  Your comments should be addressed, tell me if anything needs to be adjusted.

Since I submitted this PR, #517275  integrated mlflow-skinny and mlflow-tracing into nixpkgs. They inherit  from mlflow and use `sourceRoot` to build. Because mlflow still requires the wheel to actually run the server, these two can't use `sourceRoot` anymore. I also moved their build toward wheels. 

And sure, I'd be happy to maintain this package :)
