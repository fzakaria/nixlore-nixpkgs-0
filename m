From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Fri, 05 Dec 2025 08:42:40 +0000
Message-ID: <467747.c3615841974@nixpkgs.nixlore.dev>
In-Reply-To: <467747@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747#issuecomment-3615841974
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I found out that I forgot one dependency: `aiohttp`. I discovered this when running this command (from [mypyllant's readme](https://github.com/signalkraft/mypyllant?tab=readme-ov-file#usage)):

```bash
python3 -m myPyllant.export user password brand --country country
```

After adding `aiohttp` to the list of dependencies, the command successfully exported the data.

Fix coming up.
