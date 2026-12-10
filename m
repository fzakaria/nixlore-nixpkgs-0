From: "terminalnode" <terminalnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin-lsp: init at 271.3588.0
Date: Thu, 10 Dec 2026 23:41:07 +0000
Message-ID: <587729.c7604280078@nixpkgs.nixlore.dev>
In-Reply-To: <587729@nixpkgs.nixlore.dev>
References: <587729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587729#issuecomment-7604280078
X-GitHub-Login: terminalnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kotlin-lsp seems to be a part of [The Early Access Program](https://www.jetbrains.com/resources/eap/), meaning it stops working after some time.
> 
> For example I get this when trying to run an older version (which was working about a week ago):
> 
> ```
> IJ_JAVA_OPTIONS=
> idea.config.path=/tmp/idea-system3506375143937343174/config
> idea.system.path=/tmp/idea-system3506375143937343174/system
> Log file: /tmp/idea-system3506375143937343174/system/log/intellij-server.log
> 2026-12-10 16:29:11,730 [      1]   INFO - #c.i.i.p.CurrentProductMode - Product mode 'language_server' comes from the 'intellij.platform.product.mode' system property
> This build of kotlin-server has expired.
> The IDE will now close.
> Please download a new build from https://github.com/kotlin/kotlin-lsp
> 2026-12-10 16:29:12,114 [    452] WARNING - #c.i.l.s.b.ZR - The EAP build has expired, exiting
> 2026-12-10 16:29:12,123 [    461]   INFO - #c.i.l.s.b.ZR - License release skipped: the licensing machine never started
> ```
> 
> I don't think kotlin-lsp should be added as it is, or at least there should be a clear warning that it will stop working.

Hm, not sure what the policy is around this. There are multiple paid products in nixpkgs before, such as datagrip, the main difference here seems to be that it's free now but might not be free later. Is it enough to add something to the description, and if so is it enough to say that it's part of the EAP or should we clarify what that is?
