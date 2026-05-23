From: "Killili" <Killili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: teamspeak6-client
Date: Sat, 23 May 2026 08:55:47 +0000
Message-ID: <523080.c4524887049@nixpkgs.nixlore.dev>
In-Reply-To: <523080@nixpkgs.nixlore.dev>
References: <523080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523080#issuecomment-4524887049
X-GitHub-Login: Killili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that that issue is still present when building. 
I can DL the file via browser, too.  

But wget fails:
```bash
wget https://files.teamspeak-services.com/pre_releases/client/6.0.0-beta4/teamspeak-client.tar.gz
--2026-05-23 10:53:34--  https://files.teamspeak-services.com/pre_releases/client/6.0.0-beta4/teamspeak-client.tar.gz
Resolving files.teamspeak-services.com (files.teamspeak-services.com)... 2606:4700::6812:1d86, 2606:4700::6812:1c86, 104.18.29.134, ...
Connecting to files.teamspeak-services.com (files.teamspeak-services.com)|2606:4700::6812:1d86|:443... connected.
HTTP request sent, awaiting response... 403 Forbidden
2026-05-23 10:53:34 ERROR 403: Forbidden.
```

So TS is blocking non-human interaction, maybe?
