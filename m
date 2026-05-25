From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monophony: 4.4.6 -> 4.4.13
Date: Mon, 25 May 2026 17:01:29 +0000
Message-ID: <523930.c4535881107@nixpkgs.nixlore.dev>
In-Reply-To: <523930@nixpkgs.nixlore.dev>
References: <523930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523930#issuecomment-4535881107
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not working:
13:01 [E] __main__ (MainThread): Unhandled exception
Traceback (most recent call last):
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/windows/main_window.py", line 102, in <lambda>
    MainWindow._on_recents_changed(ref()),
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/windows/main_window.py", line 593, in _on_recents_changed
    self._home_page.update_history()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/pages/home_page.py", line 514, in update_history
    self._history_group.update_contents(new_contents)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/row_groups/row_group.py", line 69, in update_contents
    self.clear()
    ~~~~~~~~~~^^
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/row_groups/row_group.py", line 47, in clear
    super().remove(reference())
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^
TypeError: Argument 1 does not allow None as a value
13:01 [E] __main__ (MainThread): Unhandled exception
Traceback (most recent call last):
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/windows/main_window.py", line 108, in <lambda>
    MainWindow._on_queue_changed(ref(), queue, i),
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/windows/main_window.py", line 801, in _on_queue_changed
    self._queue_sidebar.update_contents(queue, song_index)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/queue_sidebar.py", line 215, in update_contents
    self._queue_group.update_contents(group.songs, song_index)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/row_groups/queue_row_group.py", line 50, in update_contents
    super().update_contents(new_songs)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/row_groups/row_group.py", line 69, in update_contents
    self.clear()
    ~~~~~~~~~~^^
  File "/nix/store/pg7maglv3izjsnshm4px0jp24lkhvqk2-monophony-4.4.7/lib/python3.13/site-packages/monophony/ui/row_groups/row_group.py", line 47, in clear
    super().remove(reference())
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^
TypeError: Argument 1 does not allow None as a value

The music plays, but the queue doesnt show correctly.
