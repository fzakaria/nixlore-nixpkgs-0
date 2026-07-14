From: "IamSmeagol" <IamSmeagol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Tue, 14 Jul 2026 21:38:06 +0000
Message-ID: <541251.c4974231542@nixpkgs.nixlore.dev>
In-Reply-To: <541251@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#issuecomment-4974231542
X-GitHub-Login: IamSmeagol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully it's all set now

I noticed that the derivation hard-codes the url for downloads, but the api provides download urls. Should those be added to the versions.json? The papermc developer discussion (in their discord) said "Please don't hard code url formats, properly parse the API responses for the urls." Should that be added here or be a new pull request?
