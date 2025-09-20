From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner: add old versions to support old darwin systems
Date: Sat, 20 Sep 2025 04:55:44 +0000
Message-ID: <444519.c3314563301@nixpkgs.nixlore.dev>
In-Reply-To: <444519@nixpkgs.nixlore.dev>
References: <444519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444519#issuecomment-3314563301
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs 25.11 will only support macOS 14 and later, as announced in the 25.05 release notes. It seems like Karabiner Elements 15 supports macOS 13 and later, so I don’t think this makes sense to do, as all of the previous versions will be for macOS versions we don’t intend to support in the upcoming release. We already dropped support for versions below macOS 11 in 25.05, so packaging Karabiner Elements 13 for Catalina especially doesn’t make sense. Let me know if I’ve misinterpreted the data here.根据 25.05 版本说明公告，Nixpkgs 25.11 将仅支持 macOS 14 及更高版本。Karabiner Elements 15 似乎支持 macOS 13 及更高版本，因此我认为此举毫无意义——所有旧版本都将针对我们计划在即将发布的版本中不再支持的 macOS 版本。我们在 25.05 版本中已停止对 macOS 11 以下版本的支持，因此专门为 Catalina 打包 Karabiner Elements 13 尤其不合逻辑。若我对数据的解读有误，请告知。

Oh, could you link the announcement? I will read it.
