From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Tue, 19 Aug 2025 17:23:43 +0000
Message-ID: <434827.c3201580449@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3201580449
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I'm on x86! See [dcgm.log](https://github.com/user-attachments/files/21860586/dcgm.log).

I am able to confirm that the build works on `aarch64-linux` for me as well. I see this in the `aarch64-linux` build logs: `No tests were found!!!` So I suspect the difference is that `aarch64-linux` isn't running tests at all.
