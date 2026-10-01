From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Thu, 01 Oct 2026 21:58:30 +0000
Message-ID: <556193.c5941488546@nixpkgs.nixlore.dev>
In-Reply-To: <556193@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#issuecomment-5941488546
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/3267678a-506a-4f51-a012-7a9781501535
Other than the small comments it seems to be fine and we will be good to go very soon. Good work!

----

I was able to download version `32023.883` of the toolchain with an older version of Xcode by adding `-buildVersion 17F109` to the download command.
```sh
xcodebuild -downloadComponent metalToolchain -exportPath /tmp/MetalExport/ -buildVersion 17F109
```
Do you think it's worth indexing the build version, and featuring it as a part of the download command as well?
