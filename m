From: "nicosomb" <nicosomb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wallabag 2.7.0-alpha.1 is available: please test the upgrade from 2.6
Date: Sun, 15 Nov 2026 10:50:48 +0000
Message-ID: <588546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588546
X-GitHub-Login: nicosomb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

I'm Nicolas, one of the wallabag maintainers. 

We just published **wallabag 2.7.0-alpha.1**, the first test release of 2.7.0. It's a big release, with changes for packagers:

- PHP 8.2 minimum, with the `fileinfo` extension (2.6 runs on PHP 7.4)
- Symfony 5.4 instead of 4.4
- New database migrations to run after the upgrade
- Configuration with environment variables: `app/config/parameters.yml` is still read, but deprecated. Set `APP_ENV=prod`, and `APP_SECRET` if you don't use `parameters.yml`
- `web/wallassets/` renamed to `web/build/`
- Pages and API endpoints you are not allowed to access now return a 404 error instead of a 403 error

Links:
- Release: https://github.com/wallabag/wallabag/releases/tag/2.7.0-alpha.1
- Upgrade documentation: https://master--wallabag-doc.netlify.app/admin/upgrade/#upgrading-from-26x-to-27x
- Blog post and docker image will be published in coming days

It's an alpha, so please don't ship it to your users yet. But testing the upgrade from 2.6 now would help us a lot before the final release. If something breaks, or if something in our docs is unclear, please [open an issue on our side](https://github.com/wallabag/wallabag/issues/new/choose) and mention 2.7.0-alpha.1. We're happy to help.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588546
