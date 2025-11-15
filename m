From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: cleanup
Date: Sat, 15 Nov 2025 11:04:10 +0000
Message-ID: <461572.c3536345363@nixpkgs.nixlore.dev>
In-Reply-To: <461572@nixpkgs.nixlore.dev>
References: <461572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461572#issuecomment-3536345363
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the protobuf unpin I believe we need
> 
>     * https://github.com/protocolbuffers/protobuf/releases/tag/v33.1
> 
>     * unpin google-cloud-cpp, but that has to wait [Tests using protobuf `Any` field `PackFrom()` method failing with protobuf 33 googleapis/google-cloud-cpp#15682 (comment)](https://github.com/googleapis/google-cloud-cpp/issues/15682#issuecomment-3481194949).

Thanks for the heads up! Let's merge https://github.com/NixOS/nixpkgs/pull/461186 first then.
