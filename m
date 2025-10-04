From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticketbooth: init at 1.2.0
Date: Sat, 04 Oct 2025 23:13:57 +0000
Message-ID: <448645.c3368596296@nixpkgs.nixlore.dev>
In-Reply-To: <448645@nixpkgs.nixlore.dev>
References: <448645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448645#issuecomment-3368596296
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/nkp9607k19a0w9z807nhx702q45xksv4-ticketbooth-1.2.0/share/ticketbooth/src/views/first_run_view.py", line 134, in _on_first_reach_done
    self._download_languages()
    ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/nkp9607k19a0w9z807nhx702q45xksv4-ticketbooth-1.2.0/share/ticketbooth/src/views/first_run_view.py", line 204, in _download_languages
    languages = tmdb.get_languages()
  File "/nix/store/nkp9607k19a0w9z807nhx702q45xksv4-ticketbooth-1.2.0/share/ticketbooth/src/providers/tmdb_provider.py", line 65, in get_languages
    return tmdb.Configuration().languages()
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/ky8d4l1rscs5xad1844vxr7kmb8gicax-python3.13-tmdbsimple-2.9.2-unstable-2025-01-07/lib/python3.13/site-packages/tmdbsimple/configuration.py", line 112, in languages
    response = self._GET(path, kwargs)
  File "/nix/store/ky8d4l1rscs5xad1844vxr7kmb8gicax-python3.13-tmdbsimple-2.9.2-unstable-2025-01-07/lib/python3.13/site-packages/tmdbsimple/base.py", line 110, in _GET
    return self._request('GET', path, params=params)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ky8d4l1rscs5xad1844vxr7kmb8gicax-python3.13-tmdbsimple-2.9.2-unstable-2025-01-07/lib/python3.13/site-packages/tmdbsimple/base.py", line 83, in _request
    params = self._get_params(params)
  File "/nix/store/ky8d4l1rscs5xad1844vxr7kmb8gicax-python3.13-tmdbsimple-2.9.2-unstable-2025-01-07/lib/python3.13/site-packages/tmdbsimple/base.py", line 68, in _get_params
    raise APIKeyError
tmdbsimple.base.APIKeyError
```
Is there setup to do i am missing?
