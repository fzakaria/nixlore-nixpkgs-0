From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bulwark writable cache
Date: Fri, 16 Oct 2026 23:24:43 +0000
Message-ID: <574870.c6226562669@nixpkgs.nixlore.dev>
In-Reply-To: <574870@nixpkgs.nixlore.dev>
References: <574870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574870#issuecomment-6226562669
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds reasonable, is there a specific case when this happens? I checked my logs and only found this which looks very different.
```
Error: The Server Reference ID did not match the expected format. Received "x".
Okt 10 04:11:48 mars bulwark[1324617]: Read more: https://nextjs.org/docs/messages/failed-to-find-server-action
Okt 10 04:11:48 mars bulwark[1324617]:     at ignore-listed frames
```
