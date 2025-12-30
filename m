From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beets: Musicbrainz lookup always fails
Date: Tue, 30 Dec 2025 20:06:52 +0000
Message-ID: <475360.c3700382429@nixpkgs.nixlore.dev>
In-Reply-To: <475360@nixpkgs.nixlore.dev>
References: <475360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475360#issuecomment-3700382429
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some bisecting and confirmed that this behavior changed with fde3a6e26dbed44056 which bumps beets from 2.3.1 to 2.4.0
