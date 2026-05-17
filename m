From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Considering other JS runtimes for yt-dlp
Date: Sun, 17 May 2026 21:16:20 +0000
Message-ID: <515927.c4472528524@nixpkgs.nixlore.dev>
In-Reply-To: <515927@nixpkgs.nixlore.dev>
References: <515927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515927#issuecomment-4472528524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion node is a better choice here

deno is recommended by upstream https://github.com/yt-dlp/yt-dlp#strongly-recommended as @Mynacol already said and closure size is in my opinion not a good argument to change that.

> also as I see now size of the node bundle maybe can be improved too as they have this:
7.34 MiB simdjson.h

If that is easily possible, yes sure.

> I know nixos users already accustomed to cope with insane store sizes... but we can do better here.

My system is 24 GB big and I usually have a close eye at new dependencies, especially dev outputs and usually intervene when things change and are added.
