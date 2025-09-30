From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ente-desktop: 1.7.11 -> 1.7.14
Date: Tue, 30 Sep 2025 03:08:39 +0000
Message-ID: <447316.c3349772828@nixpkgs.nixlore.dev>
In-Reply-To: <447316@nixpkgs.nixlore.dev>
References: <447316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447316#issuecomment-3349772828
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like darwin build is broken, something with "cp" seems to resolve to an empty string and make "cp" think it wasnt given a second argument. 

Not familiar enough with this to know more, just pointing it out.
