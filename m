From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs-slim
Date: Thu, 06 Aug 2026 11:11:52 +0000
Message-ID: <548402.c5203875572@nixpkgs.nixlore.dev>
In-Reply-To: <548402@nixpkgs.nixlore.dev>
References: <548402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548402#issuecomment-5203875572
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests that fail for me were

```
       > out/Release/node /build/node-v26.7.0/test/parallel/test-fileurltopathbuffer.js
       > out/Release/node /build/node-v26.7.0/test/parallel/test-fs-readdir-ucs2.js
```
