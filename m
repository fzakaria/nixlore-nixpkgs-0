From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] elk: 7.x -> 8.19.16 (elasticsearch, logstash, beats); drop journalbeat
Date: Tue, 03 Nov 2026 11:18:55 +0000
Message-ID: <525946.c6602435565@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#issuecomment-6602435565
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd tentatively approve this for 26.11, even though this is a little late.

I'd appreciate some testing especially by affected maintainers.

If it takes too long, the other option is to mark existing packages as insecure and offer these packages with a _8 suffix to allow 26.11 users to migrate at their own pace.
