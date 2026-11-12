From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwl: refactor and adopt
Date: Thu, 12 Nov 2026 17:40:38 +0000
Message-ID: <560426.c6831240879@nixpkgs.nixlore.dev>
In-Reply-To: <560426@nixpkgs.nixlore.dev>
References: <560426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560426#issuecomment-6831240879
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look good overall. But while we are doing a refactor, can you add the patches input? 

Then somewhere in the derivation add `inherit patches;`
