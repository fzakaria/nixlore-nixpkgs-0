From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add Language setting
Date: Tue, 13 Jan 2026 18:11:28 +0000
Message-ID: <479753.c3745708838@nixpkgs.nixlore.dev>
In-Reply-To: <479753@nixpkgs.nixlore.dev>
References: <479753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479753#issuecomment-3745708838
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this work already with
> 
> ```shell
> LANGUAGE=nl_NL.UTF-8 signal-desktop
> ```
> 
> ?

it does, yes
The main difference is that adding it here means that one doesn't have to add this manually each launch and it also gives one an easy way to set a default for stuff like the desktop icon that is being generated during install.
