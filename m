From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tribler: "Could not open checkpoint" and "download_config.spec not found"
Date: Mon, 23 Feb 2026 10:14:54 +0000
Message-ID: <493271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493271
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When I try to open tribler, I face these issues : "Could not open checkpoint" and ".Tribler/8.0/download_config.spec not found"

### Steps to reproduce

launching tribler from terminal

### Expected behaviour

should start

### Screenshots

_No response_

### Relevant log output
```console
:~$ tribler
INFO:tribler.run:Run Tribler: {'torrent': '', 'log_level': 'INFO', 'server': False}
INFO:tribler.run:Root state dir: /home/thatoo/.Tribler
INFO:tribler.tribler_config:Load: /home/thatoo/.Tribler/8.0/configuration.json.
INFO:tribler.run:Creating session. API port: 0. API key: 79884815f4936db68eb26f05ad4a2f70.
WARNING:tribler.core.session:Broken, but recoverable private key detected!
INFO:RESTManager:Starting RESTManager...
INFO:RESTManager:Set security scheme and apply to all endpoints
INFO:RESTManager:Remove head
/nix/store/qdnl02js69yngr8f3z1kgih7jqr8zmdm-python3.12-apispec-6.8.4/lib/python3.12/site-packages/apispec/ext/marshmallow/openapi.py:134: UserWarning: Multiple schemas resolved to the name HandledError. The name has been modified. Either manually add each of the schemas with a different name or provide a custom schema_name_resolver.
  name = get_unique_schema_name(self.spec.components, name)
/nix/store/qdnl02js69yngr8f3z1kgih7jqr8zmdm-python3.12-apispec-6.8.4/lib/python3.12/site-packages/apispec/ext/marshmallow/openapi.py:134: UserWarning: Multiple schemas resolved to the name AddTrackerRequest. The name has been modified. Either manually add each of the schemas with a different name or provide a custom schema_name_resolver.
  name = get_unique_schema_name(self.spec.components, name)
/nix/store/qdnl02js69yngr8f3z1kgih7jqr8zmdm-python3.12-apispec-6.8.4/lib/python3.12/site-packages/apispec/ext/marshmallow/openapi.py:134: UserWarning: Multiple schemas resolved to the name AddTrackerResponse. The name has been modified. Either manually add each of the schemas with a different name or provide a custom schema_name_resolver.
  name = get_unique_schema_name(self.spec.components, name)
/nix/store/qdnl02js69yngr8f3z1kgih7jqr8zmdm-python3.12-apispec-6.8.4/lib/python3.12/site-packages/apispec/ext/marshmallow/openapi.py:134: UserWarning: Multiple schemas resolved to the name GetMetainfoResponse. The name has been modified. Either manually add each of the schemas with a different name or provide a custom schema_name_resolver.
  name = get_unique_schema_name(self.spec.components, name)
INFO:RESTManager:Http enabled
INFO:RESTManager:Starting HTTP REST API server on port 0...
INFO:RESTManager:HTTP REST API server started on port 39655
INFO:RESTManager:Swagger docs: http://127.0.0.1:39655/docs
INFO:RESTManager:Swagger JSON: http://127.0.0.1:39655/docs/swagger.json
INFO:IPv8CommunityLoader:Loading overlay <class 'abc.DatabaseComponent'>
INFO:IPv8CommunityLoader:Loading overlay <class 'ipv8.dht.discovery.DHTDiscoveryCommunity'>
INFO:DHTDiscoveryCommunity:DHT community initialized (peer mid b'cc68ae6aa62a5b67db90f353cad0e9cfbabc2658')
INFO:IPv8CommunityLoader:Loading overlay <class 'tribler.core.recommender.community.RecommenderCommunity'>
INFO:IPv8CommunityLoader:Loading overlay <class 'tribler.core.rendezvous.community.RendezvousCommunity'>
INFO:IPv8CommunityLoader:Loading overlay <class 'abc.RSSComponent'>
INFO:TrackerManager:No tracker blacklist file found at /home/thatoo/.Tribler/8.0/tracker_blacklist.txt.
INFO:IPv8CommunityLoader:Loading overlay <class 'abc.TorrentCheckerComponent'>
INFO:IPv8CommunityLoader:Loading overlay <class 'tribler.core.tunnel.community.TriblerTunnelCommunity'>
INFO:TriblerTunnelCommunity:Exit settings: BT=False, IPv8=False
INFO:TriblerTunnelCommunity:Using DispatcherEndpoint with flags {8, 1}
INFO:IPv8CommunityLoader:Loading overlay <class 'abc.VersioningComponent'>
INFO:IPv8CommunityLoader:Loading overlay <class 'tribler.core.content_discovery.community.ContentDiscoveryCommunity'>
INFO:ContentDiscoveryCommunity:Content Discovery Community initialized (peer mid b'cc68ae6aa62a5b67db90f353cad0e9cfbabc2658')
INFO:IPv8CommunityLoader:Finished loading communities!
INFO:tribler.core.libtorrent.download_manager.download_manager:Creating a session
INFO:tribler.core.libtorrent.download_manager.download_manager:Hops: 0.
INFO:tribler.core.libtorrent.download_manager.download_manager:Libtorrent ip+port set to 0.0.0.0:0
INFO:tribler.core.libtorrent.download_manager.download_manager:could not load libtorrent state, got exception: FileNotFoundError(2, 'No such file or directory'). starting from scratch
INFO:tribler.core.libtorrent.download_manager.download_manager:Started libtorrent session for 0 hops on port 39419
INFO:DownloadManager:Load checkpoints...
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/802e6b3e61606eed22db263d349156816fd185b5.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/20b385f2a2429ed562a8c12e5826993fd82ff65e.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/a9ceae17d9d49a9d6ddbd31e37c9724fd23edbc2.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/584b344150a32f60e6092e0909ef4c3d0ba0095e.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/89f0835dc2def218ec4bac73da6be6b8c20534ea.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/e571097a50c905ecc63a50cbf8f65fbc6ea9c7f6.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/343c6fa8f5b0e0413d604487192f6e1b0709f595.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/c06b04e8a8fde0bce711138bd5dbba8e00f03e74.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/be258461d04a37af38e5e1d47c6b4e3f7c700f6e.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/4bfb7cfd1e25d28c5891eec2cf0804effaff9465.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/5d9908494d6a5767d3a475716a04820a43392ac6.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/b957337164f8de395c500a01e1fcb84355cbb333.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
INFO:tribler.core.libtorrent.download_manager.download_manager:Creating a session
INFO:tribler.core.libtorrent.download_manager.download_manager:Hops: 1.
INFO:tribler.core.libtorrent.download_manager.download_manager:Libtorrent ip+port set to 0.0.0.0:0
INFO:tribler.core.libtorrent.download_manager.download_manager:Started libtorrent session for 1 hops on port 0
ERROR:DownloadManager:Could not open checkpoint file /home/thatoo/.Tribler/dlcheckpoints/00f87ede1dc880f704b46ba68b491b446df83ed8.conf
Traceback (most recent call last):
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1930, in _handle_configspec
    configspec = ConfigObj(configspec,
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1235, in _load
    raise IOError('Config file not found: "%s".' % self.filename)
OSError: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/core/libtorrent/download_manager/download_manager.py", line 1052, in load_checkpoint
    conf_obj = ConfigObj(str(filename), configspec=DownloadConfig.get_spec_file_name(self.config),
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1224, in __init__
    self._load(infile, configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1320, in _load
    self._handle_configspec(configspec)
  File "/nix/store/0jrsvbvb27mc6n801kjndz8dizrlmwmx-python3.12-configobj-5.0.9/lib/python3.12/site-packages/configobj/__init__.py", line 1939, in _handle_configspec
    raise IOError('Reading configspec failed: %s' % e)
OSError: Reading configspec failed: Config file not found: "/home/thatoo/.Tribler/8.0/download_config.spec".
ERROR:tribler.core.session:Uncaught exception: Traceback (most recent call last):
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/bin/..tribler-wrapped-wrapped", line 9, in <module>
    sys.exit(main_sync())
             ^^^^^^^^^^^
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/run.py", line 329, in main_sync
    asyncio.run(main())
  File "/nix/store/jwzi5g2kaf3mh4dvcajz35wrz2hdarq9-python3-3.12.12/lib/python3.12/asyncio/runners.py", line 195, in run
    return runner.run(main)
           ^^^^^^^^^^^^^^^^
  File "/nix/store/jwzi5g2kaf3mh4dvcajz35wrz2hdarq9-python3-3.12.12/lib/python3.12/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jwzi5g2kaf3mh4dvcajz35wrz2hdarq9-python3-3.12.12/lib/python3.12/asyncio/base_events.py", line 691, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/run.py", line 313, in main
    icon = None if headless else spawn_tray_icon(session, config)
                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0a50797dzak32bb2cfdyxszk7zxfd0bk-tribler/lib/python3.12/site-packages/tribler/run.py", line 253, in spawn_tray_icon
    import pystray
  File "/nix/store/2dpyldm7dppaad3cic3y4b9lsjhsllg6-python3.12-pystray-0.19.5/lib/python3.12/site-packages/pystray/__init__.py", line 64, in <module>
    Icon = backend().Icon
           ^^^^^^^^^
  File "/nix/store/2dpyldm7dppaad3cic3y4b9lsjhsllg6-python3.12-pystray-0.19.5/lib/python3.12/site-packages/pystray/__init__.py", line 56, in backend
    return candidate()
           ^^^^^^^^^^^
  File "/nix/store/2dpyldm7dppaad3cic3y4b9lsjhsllg6-python3.12-pystray-0.19.5/lib/python3.12/site-packages/pystray/__init__.py", line 28, in appindicator
    from . import _appindicator as backend; return backend
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2dpyldm7dppaad3cic3y4b9lsjhsllg6-python3.12-pystray-0.19.5/lib/python3.12/site-packages/pystray/_appindicator.py", line 20, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/87gl26h02p1zsq9dg5rh41mdzryj654n-python3.12-pygobject-3.54.5/lib/python3.12/site-packages/gi/__init__.py", line 132, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gtk not available
NoneType: None
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/99f9ksfwybf3naavcfs42wjyssqiliq5-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 25.11 (Xantusia), 25.11.20260207.23d72da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/thatoo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/thatoo/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/thatoo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/thatoo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/thatoo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/02h40bs0qvrc86mbjnflc9jh9dsica8s-lix-2.93.3/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/99f9ksfwybf3naavcfs42wjyssqiliq5-source`

### Notify maintainers

@squalus
@DominicWrege
@fpletz
@LordGrimmauld

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493271
