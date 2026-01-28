From: "slavachertanovo" <slavachertanovo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Wed, 28 Jan 2026 20:32:35 +0000
Message-ID: <444604.c3813796009@nixpkgs.nixlore.dev>
In-Reply-To: <444604@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#issuecomment-3813796009
X-GitHub-Login: slavachertanovo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to ask upstream about adding

sure it is, but asking upstream to fix any nixpkgs regression is not the best way to make nixpkgs more popular. As for me, upstream POV wont ever understand what is the question: it's completely fine when secrets are included in a single json file which is controllable by standard FHS permission, what should they change?
and there are more parameters are able to be added this way to peer, https://yggdrasil-network.github.io/configurationref.html like password, sni, etc

>It's a bit ugly these end up in the config file at all

unless we have a private store with proper permission management it's always will be this kind of ugly, sorry. Much modules in my private config are using the same encrypted configFile scheme for exactly this reason.
