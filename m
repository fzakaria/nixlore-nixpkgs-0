From: "slavachertanovo" <slavachertanovo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Wed, 28 Jan 2026 19:07:49 +0000
Message-ID: <444604.c3813330834@nixpkgs.nixlore.dev>
In-Reply-To: <444604@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#issuecomment-3813330834
X-GitHub-Login: slavachertanovo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be late for the party but there is one significant usecase removed with configFile option. We can have password-protected peers and with "configFile" we can just add the whole file into encrypted secrets to hide the passwords. And without this option it's impossible, so password goes to the store. 
 `Listen: [
   tcp://0.0.0.0:1234?password=testpassword
   ]`
