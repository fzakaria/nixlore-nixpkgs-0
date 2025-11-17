From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] newsflash: 4.1.4 -> 4.2.1
Date: Mon, 17 Nov 2025 03:13:17 +0000
Message-ID: <462330.c3539783290@nixpkgs.nixlore.dev>
In-Reply-To: <462330@nixpkgs.nixlore.dev>
References: <462330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462330#issuecomment-3539783290
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/38f4ec9d-cb30-4f27-879e-6f075223caa0
```
2025-11-17T03:11:35.509031Z  INFO news_flash_gtk::app::imp: Newsflash VERSION=4.2.1 APP_ID=io.gitlab.news_flash.NewsFlash
2025-11-17T03:11:35.910866Z  INFO news_flash: Loading backend backend_id=local_rss
2025-11-17T03:11:35.910904Z  INFO news_flash::feed_api_implementations::local::cache: Attempting to open local cache file path="/home/aleksana/.config/news-flash/local_rss_cache.json"
2025-11-17T03:11:35.910943Z  INFO news_flash_gtk::app::imp: Successful load from config
2025-11-17T03:11:35.910961Z  INFO news_flash_gtk::settings: Attempting to open Newsflash config file path="/home/aleksana/.config/news-flash/newsflash_gtk.json"
2025-11-17T03:11:36.252900Z  INFO news_flash_gtk::article_view::webview::imp: webkit_version=2.50.1
2025-11-17T03:11:36.367437Z  WARN news_flash_gtk::article_view: Can't redraw article view. No article is on display.

(news-flash:696058): Gsk-WARNING **: 11:11:36.597: The new GL renderer has been renamed to gl. Try GSK_RENDERER=help
2025-11-17T03:11:36.605925Z  INFO news_flash_gtk::app: schedule sync sync_interval=Some(900)
2025-11-17T03:11:36.609234Z  INFO news_flash_gtk::app::imp: plugin_id=Some(PluginID("local_rss"))

** (process:2): WARNING **: 11:11:36.743: Can't connect to a11y bus: Could not connect: No such file or directory

** (process:2): WARNING **: 11:11:39.561: Can't connect to a11y bus: Could not connect: No such file or directory

** (process:2): WARNING **: 11:11:39.681: Can't connect to a11y bus: Could not connect: No such file or directory
2025-11-17T03:11:39.748567Z  INFO news_flash_gtk::util: ping succeeded ping_url=http://example.com/

** (process:2): WARNING **: 11:12:07.731: Can't connect to a11y bus: Could not connect: No such file or directory
```
Maybe I have to install it to get dbus service?
