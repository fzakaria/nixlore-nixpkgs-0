From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knossosnet: 1.3.1 -> 1.3.2, modernize
Date: Thu, 12 Feb 2026 01:05:21 +0000
Message-ID: <489579.c3888099636@nixpkgs.nixlore.dev>
In-Reply-To: <489579@nixpkgs.nixlore.dev>
References: <489579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489579#issuecomment-3888099636
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver can we try adding 
```
env = {
  AVALONIA_TELEMETRY_OPTOUT="1";
};
```
to fix the darwin errors?
