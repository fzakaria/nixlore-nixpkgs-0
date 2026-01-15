From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Thu, 15 Jan 2026 12:08:18 +0000
Message-ID: <450587.c3754418131@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#issuecomment-3754418131
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A three-year-old protobuf version? That's highly disappointing. https://protobuf.dev/support/version-support/#cpp

Indeed, but it is the version they ask for: https://github.com/microsoft/onnxruntime/blob/v1.23.2/cmake/deps.txt#L40



> Marking with `fullProtobuf` as broken quietly disables Frigate. Looking at Frigate right now.
> 
> After disabling `fullProtobuf` we're back here, where tensorflow-bin and onnxruntime introduce wildly different protobuf versions into the Python interpreter, leading to symbol overload and segfaults.

:')
