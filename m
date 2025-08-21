From: "b-eyselein" <b-eyselein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 01.10.02.76 -> 02.02.00.85
Date: Thu, 21 Aug 2025 08:00:26 +0000
Message-ID: <427468.c3209435720@nixpkgs.nixlore.dev>
In-Reply-To: <427468@nixpkgs.nixlore.dev>
References: <427468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427468#issuecomment-3209435720
X-GitHub-Login: b-eyselein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried building the new version, but the build fails (both on my local machine and also in the workflow). My build shows this error:

```
/build/source/src/libslic3r/PrintBase.cpp:83: error: 'change_extension' is not a member of 'boost::filesystem'
   83 |             filename = boost::filesystem::change_extension(filename, default_ext);
```

This problem should be fixed by the patch file `0004-Remove-deprecated-Boost-filesystem-header.patch`. Should the patch files really be deleted?
