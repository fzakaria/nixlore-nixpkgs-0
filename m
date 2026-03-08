From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] edmarketconnector: add addonLibs
Date: Sun, 08 Mar 2026 18:37:33 +0000
Message-ID: <497541.c4019748692@nixpkgs.nixlore.dev>
In-Reply-To: <497541@nixpkgs.nixlore.dev>
References: <497541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497541#issuecomment-4019748692
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@libewa Would you mind giving me a list of all the EDMC addons you know are functional right now? Maybe its only a handful and its worth simply packaging those instead of introducing something kinda jank like this. My biggest issue is that it doesnt introduce a fix in any sense, people could already overwrite the package. This doesnt introduce a programs.edmarkconnector module for setting addon libs or anything like that, so its not really cleaner than the current thing people can do. 

I have no real idea whats needed, but i would like to look into packaging addons instead because of that. Maybe its simple enough, one little patch to EDMC, 5 little packages for addons, and done. A girl can dream lol
