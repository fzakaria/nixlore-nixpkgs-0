From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Tue, 19 May 2026 10:53:10 +0000
Message-ID: <490941.c4487025487@nixpkgs.nixlore.dev>
In-Reply-To: <490941@nixpkgs.nixlore.dev>
References: <490941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490941#issuecomment-4487025487
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is generally an issue with the GTK platform theme, not Okular. It needs to be fixed somehow, we can't just keep slapping wrapGAppsHook on every single Qt app that may want to open a file dialog.
