From: "ItsLiyua" <ItsLiyua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 27 Apr 2026 07:50:17 +0000
Message-ID: <479368.c4325164934@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4325164934
X-GitHub-Login: ItsLiyua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to see hytale packaged even if it's just via a runtime download. It's the same that's done with steam and it still lets you _somewhat_ declare what's on your system. If you have to imperatively install the flatpak there'll be components that aren't even named in the configuration file. 
Even if it's not 100% reproducible it's still better than not packaging it at all.
You could add a warning to the build script that shows on every build unless it is disabled using an override.
