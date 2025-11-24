From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8..10}.packages: init as recursed set
Date: Mon, 24 Nov 2025 19:06:06 +0000
Message-ID: <462339.c3572292155@nixpkgs.nixlore.dev>
In-Reply-To: <462339@nixpkgs.nixlore.dev>
References: <462339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462339#issuecomment-3572292155
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this not showing new packages in the eval job?

Ah, it doesn't like recursing attributes with `.` in them.  Fixed.
