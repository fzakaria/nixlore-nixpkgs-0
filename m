From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Wed, 15 Jul 2026 08:07:50 +0000
Message-ID: <541251.c4978287258@nixpkgs.nixlore.dev>
In-Reply-To: <541251@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#issuecomment-4978287258
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that the derivation hard-codes the url for downloads, but the api provides download urls. Should those be added to the versions.json? The papermc developer discussion (in their discord) said "Please don't hard code url formats, properly parse the API responses for the urls." Should that be added here or be a new pull requests

That's a good idea, and its perfect to add here as its v3 api functionality. 

Feel free to re-request me for review once your done.
