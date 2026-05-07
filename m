From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Considering other JS runtimes for yt-dlp
Date: Thu, 07 May 2026 13:55:25 +0000
Message-ID: <515927.c4397739915@nixpkgs.nixlore.dev>
In-Reply-To: <515927@nixpkgs.nixlore.dev>
References: <515927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515927#issuecomment-4397739915
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please closely read the rationale of upstream in this wiki page: https://github.com/yt-dlp/yt-dlp/wiki/EJS. Please talk to upstream if you want to see the defaults (only deno enabled by default) changed.

I don't see a reason to do anything in nixpkgs because of two points:
- If you want to use another JS engine, you can just add it to your PATH and add a flag to your local yt-dlp config file.
- The yt-dlp package in nixpkgs is made so that you can override the deno input with any of the other JS engines and you get a yt-dlp that precisely finds the new JS engine.
