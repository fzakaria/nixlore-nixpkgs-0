From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-authenticator: init at 1.0.0
Date: Wed, 13 Aug 2025 06:31:29 +0000
Message-ID: <429909.c3182358153@nixpkgs.nixlore.dev>
In-Reply-To: <429909@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909#issuecomment-3182358153
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Personally, I think we should wait until Proton releases the source code. Their marketing is very misleading as this is supposed to be release as free software, but source is not yet available.
> 
> Isn't the source available here: https://github.com/protonpass/proton-pass-common ? I see proton-authenticator but I'm not sure if it's the correct code for desktop.

I'm pretty sure what's missing is the Tauri wrapper as @felschr mentioned in a previous comment:

> The code for common libraries as well as Android & iOS apps is available here under GPL 3.0:
> https://github.com/protonpass/proton-pass-common/tree/main
> https://github.com/protonpass/android-authenticator
> https://github.com/protonpass/ios-authenticator

> What's missing is the Tauri wrapper for the desktop app, however.
> To be on the safe side I marked it as unfree for now.
