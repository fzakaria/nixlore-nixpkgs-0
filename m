From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: composeAndroidPackages fails to build when platformVersions set to latest
Date: Sat, 06 Dec 2025 20:55:39 +0000
Message-ID: <468525.c3621112392@nixpkgs.nixlore.dev>
In-Reply-To: <468525@nixpkgs.nixlore.dev>
References: <468525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468525#issuecomment-3621112392
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
"packages"."sources"."14": Sources for Android 14
"packages"."sources"."15": Sources for Android 15
"packages"."sources"."16": Sources for Android 16
"packages"."sources"."17": Sources for Android 17
"packages"."sources"."18": Sources for Android 18
"packages"."sources"."19": Sources for Android 19
"packages"."sources"."20": Sources for Android 20
"packages"."sources"."21": Sources for Android 21
"packages"."sources"."22": Sources for Android 22
"packages"."sources"."23": Sources for Android 23
"packages"."sources"."24": Sources for Android 24
"packages"."sources"."25": Sources for Android 25
"packages"."sources"."26": Sources for Android 26
"packages"."sources"."27": Sources for Android 27
"packages"."sources"."28": Sources for Android 28
"packages"."sources"."29": Sources for Android 29
"packages"."sources"."30": Sources for Android 30
"packages"."sources"."31": Sources for Android 31
"packages"."sources"."32": Sources for Android 32
"packages"."sources"."33": Sources for Android 33
"packages"."sources"."34": Sources for Android 34
"packages"."sources"."35": Sources for Android 35
"packages"."sources"."36": Sources for Android 36
"packages"."sources"."36.1": Sources for Android 36.1
```

I don't particularly know what to do about this other than making a major change to androidenv. Google has made the SDK levels (which are typically an integer) into a version number for the first time ever.
